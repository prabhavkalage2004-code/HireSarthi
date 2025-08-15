public class ZipCodeName {
    @InvocableMethod(label='Get City from Zip Code' description='Finds the city for a given US zip code' callout=true)
    public static List<String> getCityForZipCode(List<Integer> zipCodes) {
        List<String> results = new List<String>();

        try {
            Integer zipCodeToFind = zipCodes[0];

            Http h = new Http();
            HttpRequest req = new HttpRequest();
            req.setEndpoint('https://api.zipcodestack.com/v1/search?codes=' + zipCodeToFind + '&country=us');
            req.setMethod('GET');
            req.setHeader('apikey', 'zip_live_TlFtw7qQujZ0X76983fyyjHmIOh7xdaNBhJvat4a'); // Replace YOUR_API_KEY

            HttpResponse res = h.send(req);

            if (res.getStatusCode() == 200) {
                Map<String, Object> responseMap = (Map<String, Object>) JSON.deserializeUntyped(res.getBody());
                Map<String, Object> resultMap = (Map<String, Object>) responseMap.get('results');

                if (resultMap != null && resultMap.containsKey(String.valueOf(zipCodeToFind))) {
                    List<Object> zipData = (List<Object>) resultMap.get(String.valueOf(zipCodeToFind));
                    if (!zipData.isEmpty()) {
                        Map<String, Object> finalZipResult = (Map<String, Object>) zipData[0];
                        String cityName = (String) finalZipResult.get('city');
                        results.add(cityName != null ? cityName : 'City not found');
                    } else {
                        results.add('No data for this zip code');
                    }
                } else {
                    results.add('Invalid zip code or no results');
                }
            } else {
                results.add('API call failed: ' + res.getStatus());
            }

        } catch (Exception e) {
            results.add('Error: ' + e.getMessage());
        }

        return results;
    }
}