package com.yuan.util;

import org.springframework.web.multipart.MultipartFile;
import java.util.Arrays;
import java.util.HashSet;
import java.util.Set;

public class ImageValidator {

    private static final long MAX_FILE_SIZE = 10 * 1024 * 1024;

    private static final Set<String> ALLOWED_CONTENT_TYPES = new HashSet<>(Arrays.asList(
            "image/jpeg",
            "image/jpg",
            "image/png",
            "image/gif",
            "image/webp",
            "image/bmp",
            "image/svg+xml"
    ));

    private static final Set<String> ALLOWED_EXTENSIONS = new HashSet<>(Arrays.asList(
            ".jpg", ".jpeg", ".png", ".gif", ".webp", ".bmp", ".svg"
    ));

    public static void validate(MultipartFile file) {
        if (file == null || file.isEmpty()) {
            throw new IllegalArgumentException("请选择要上传的文件");
        }

        validateFileSize(file);
        validateContentType(file);
        validateFileExtension(file);
    }

    private static void validateFileSize(MultipartFile file) {
        if (file.getSize() > MAX_FILE_SIZE) {
            throw new IllegalArgumentException("文件大小不能超过10MB，当前文件大小：" + formatFileSize(file.getSize()));
        }
    }

    private static void validateContentType(MultipartFile file) {
        String contentType = file.getContentType();
        if (contentType == null || !ALLOWED_CONTENT_TYPES.contains(contentType.toLowerCase())) {
            throw new IllegalArgumentException("不支持的文件类型，仅允许上传：JPG、PNG、GIF、WebP、BMP、SVG格式的图片");
        }
    }

    private static void validateFileExtension(MultipartFile file) {
        String originalFilename = file.getOriginalFilename();
        if (originalFilename == null || originalFilename.isEmpty()) {
            throw new IllegalArgumentException("文件名不能为空");
        }

        String extension = getFileExtension(originalFilename).toLowerCase();
        if (!ALLOWED_EXTENSIONS.contains(extension)) {
            throw new IllegalArgumentException("不支持的文件扩展名，仅允许上传：.jpg, .png, .gif, .webp, .bmp, .svg格式的图片");
        }

        if (!isExtensionMatchesContentType(extension, file.getContentType())) {
            throw new IllegalArgumentException("文件扩展名与实际类型不匹配，可能存在安全风险");
        }
    }

    private static String getFileExtension(String filename) {
        int lastDotIndex = filename.lastIndexOf('.');
        if (lastDotIndex == -1) {
            return "";
        }
        return filename.substring(lastDotIndex);
    }

    private static boolean isExtensionMatchesContentType(String extension, String contentType) {
        switch (extension) {
            case ".jpg":
            case ".jpeg":
                return contentType != null && (contentType.contains("jpeg") || contentType.contains("jpg"));
            case ".png":
                return contentType != null && contentType.contains("png");
            case ".gif":
                return contentType != null && contentType.contains("gif");
            case ".webp":
                return contentType != null && contentType.contains("webp");
            case ".bmp":
                return contentType != null && contentType.contains("bmp");
            case ".svg":
                return contentType != null && contentType.contains("svg+xml");
            default:
                return false;
        }
    }

    private static String formatFileSize(long bytes) {
        if (bytes < 1024) {
            return bytes + " B";
        } else if (bytes < 1024 * 1024) {
            return String.format("%.2f KB", bytes / 1024.0);
        } else {
            return String.format("%.2f MB", bytes / (1024.0 * 1024));
        }
    }

}
