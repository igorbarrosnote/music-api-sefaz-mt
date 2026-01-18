package com.musicapi.service;

import com.musicapi.dto.AlbumImageResponseDTO;
import io.minio.*;
import io.minio.messages.Item;
import lombok.RequiredArgsConstructor;
import lombok.extern.slf4j.Slf4j;
import org.springframework.beans.factory.annotation.Value;
import org.springframework.stereotype.Service;
import org.springframework.web.multipart.MultipartFile;
import io.minio.BucketExistsArgs;

import java.util.ArrayList;
import java.util.List;

@Service
@RequiredArgsConstructor
@Slf4j
public class AlbumImageService {

    private final MinioClient minioClient;

    @Value("${minio.bucket-name:album-covers}")
    private String bucketName;

    public AlbumImageResponseDTO uploadImage(MultipartFile file, Long albumId) {
        try {
            String objectName = albumId + "/" + file.getOriginalFilename();
            minioClient.putObject(
                    PutObjectArgs.builder()
                            .bucket(bucketName)
                            .object(objectName)
                            .stream(file.getInputStream(), file.getSize(), -1)
                            .contentType(file.getContentType())
                            .build());

            return AlbumImageResponseDTO.builder()
                    .url("http://localhost:9000/" + bucketName + "/" + objectName)
                    .bucket(bucketName)
                    .objectName(objectName)
                    .build();
        } catch (Exception e) {
            log.error("Upload falhou: {}", e.getMessage());
            throw new RuntimeException("Upload falhou", e);
        }
    }

    public List<AlbumImageResponseDTO> getAlbumImages(Long albumId) {
        try {
            // TEST BUCKET EXISTS
            boolean bucketExists = minioClient.bucketExists(
                    BucketExistsArgs.builder().bucket(bucketName).build());
            log.info("=== TEST bucket={} exists={} ===", bucketName, bucketExists);

            String prefix = albumId + "/";
            List<AlbumImageResponseDTO> images = new ArrayList<>();

            Iterable<Result<Item>> results = minioClient.listObjects(
                    ListObjectsArgs.builder()
                            .bucket(bucketName)
                            .prefix(prefix)
                            .recursive(true)
                            .build());

            // LOG DEBUG ITERATOR
            log.info("=== DEBUG MinIO list albumId={} prefix={} iterator hasNext={} ===", albumId, prefix,
                    results.iterator().hasNext());

            int count = 0;
            for (Result<Item> result : results) {
                Item item = result.get();
                log.info("Item encontrado: {} size={} isDir={}", item.objectName(), item.size(), item.isDir());
                count++;
                if (!item.isDir()) {
                    images.add(AlbumImageResponseDTO.builder()
                            .url("http://localhost:9000/" + bucketName + "/" + item.objectName())
                            .bucket(bucketName)
                            .objectName(item.objectName())
                            .build());
                }
            }
            log.info("=== Total items listados: {} imagens filtradas: {} ===", count, images.size());

            return images;
        } catch (Exception e) {
            log.error("List falhou albumId {}: {}", albumId, e.getMessage(), e);
            return List.of();
        }
    }
}