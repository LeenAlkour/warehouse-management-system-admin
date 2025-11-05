String getImageUrl(String baseUrl, String imagePath) {
  baseUrl = baseUrl.endsWith('/') ? baseUrl : '$baseUrl/';
  imagePath = imagePath.startsWith('/') ? imagePath.substring(1) : imagePath;
  return baseUrl + imagePath;
}