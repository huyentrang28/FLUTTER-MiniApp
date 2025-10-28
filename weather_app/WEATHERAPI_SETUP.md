# WeatherAPI.com Setup Guide

## ✅ Đã cập nhật code để sử dụng WeatherAPI.com

### **Thay đổi chính:**

1. **API Endpoint**: 
   - Cũ: `https://api.openweathermap.org/data/2.5/weather`
   - Mới: `https://api.weatherapi.com/v1/current.json`

2. **API Key Parameter**:
   - Cũ: `appid=YOUR_API_KEY`
   - Mới: `key=YOUR_API_KEY`

3. **JSON Structure**: Cập nhật để phù hợp với WeatherAPI.com response format

### **Cấu trúc JSON mới:**

```json
{
  "location": {
    "name": "Ho Chi Minh City"
  },
  "current": {
    "temp_c": 28.0,
    "feelslike_c": 32.0,
    "humidity": 75,
    "wind_kph": 15.0,
    "condition": {
      "text": "Partly cloudy",
      "icon": "//cdn.weatherapi.com/weather/64x64/day/116.png"
    }
  }
}
```

### **Mapping fields:**

| WeatherAPI.com | App Field | Description |
|----------------|-----------|-------------|
| `location.name` | `location` | Tên thành phố |
| `current.temp_c` | `temperature` | Nhiệt độ (°C) |
| `current.feelslike_c` | `feelsLike` | Cảm giác như (°C) |
| `current.humidity` | `humidity` | Độ ẩm (%) |
| `current.wind_kph` | `windSpeed` | Tốc độ gió (km/h) |
| `current.condition.text` | `description` | Mô tả thời tiết |
| `current.condition.icon` | `icon` | Icon thời tiết |

### **API Key của bạn:**
```
0c6d1d09ac254aca8b5111455252610
```

### **Test API trực tiếp:**

1. **Theo tọa độ:**
   ```
   https://api.weatherapi.com/v1/current.json?key=0c6d1d09ac254aca8b5111455252610&q=10.8231,106.6297&aqi=no
   ```

2. **Theo tên thành phố:**
   ```
   https://api.weatherapi.com/v1/current.json?key=0c6d1d09ac254aca8b5111455252610&q=Ho Chi Minh City&aqi=no
   ```

### **Ưu điểm của WeatherAPI.com:**

- ✅ **Miễn phí**: 1 triệu requests/tháng
- ✅ **Nhanh**: Response time tốt
- ✅ **Đáng tin cậy**: Uptime cao
- ✅ **Dễ sử dụng**: API đơn giản
- ✅ **Hỗ trợ tốt**: Documentation chi tiết

### **Các tính năng bổ sung có thể thêm:**

1. **Forecast**: 3 ngày dự báo
2. **Air Quality**: Chỉ số chất lượng không khí
3. **Astronomy**: Thông tin mặt trời/mặt trăng
4. **Alerts**: Cảnh báo thời tiết

### **Debug:**

Nếu vẫn gặp lỗi, kiểm tra:
1. API key có đúng không
2. Internet connection
3. Console logs để xem chi tiết lỗi
4. Test API trực tiếp trên browser

### **Hot Reload:**

Sau khi cập nhật code, nhấn `r` trong terminal để hot reload app.
