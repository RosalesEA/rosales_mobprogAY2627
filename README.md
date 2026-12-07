# EJ Anthony E. Rosales, BSIT-MWA
### INF247
### 2024-1003520

Laboratory 3A: Layout Widgets

Files

I’ve renamed newsfeed_card.dart to post_card.dart (NewsFeedCard -> PostCard) and notification.dart to custom_info.dart (Notification -> CustomInformation). Also added custom_button.dart (CustomButton) and rebuilt profile_screen.dart as the ‘profile’ page.

Enhancements

1. Name & Images - My name is now the profile name. Both PostCard and CustomInformation now take an image value (asset or network url – if it starts with http then it’s a NetworkImage, else AssetImage and if it’s empty then it’s a person icon). These are passed down from newsfeed_screen and notification_screen.

2. Followers/Following - This is actually my own number next to the Follow/Message button (CustomButton).

3. Re-using the Post Card - In the Posts tab of the profile, I am using the post card (same as in the news feed) to show my wall post and its likes/date/image.

4. About Tab - This tab contains CustomInformation rows regarding myself (where I’m studying, my interests, etc.) with either an image/icon.

5. Photos Tab - This just uses GridView.count (2 columns) to show the photos.

How did I integrate these?

The profile screen is a DefaultTabController with a TabBar (Posts/About/Photos) and a TabBarView. Each tab is built via its own method (_posts/_about/_photos) which returns the widget (i.e. no repeat layout code). All the profile screen does is supply the data.

Challenges

1. How to re-use the post card outside of the news feed? It needed the profile image/current user image (which only the news feed had). I’ve made imageUrl/profileImageUrl/currentUserImage all optional (with default = “”) and therefore if the value is blank it will show a person icon.

2. Asset Image vs Network Image - How do I get one field to do both? Easy! Just put a little check on the value (if it starts with http then return a NetworkImage/AssetImage/else null).

3. Re-using the notification widget in the About tab. This always prints ‘Posted:’ before the text (which makes no sense in the About section). Therefore, I’ve taken out the ‘Posted:’ in the widget and now in the notification_screen I add this to the text being passed through (so that the look of the notification is the same). Additionally, I’ve added an optional icon (as some of the rows in the About have icons rather than images).

4. TabBarView in a ScrollView – the TabBarView needs to have a bounded height. Therefore I’ve put this inside a SizedBox (with a fixed height) within the SingleChildScrollView. I’ve also set primary to false on the GridView so that there isn’t any conflict with the page scrolling.

5. CustomText - the Lab Code uses CustomText however I already have a CustomFont widget in my app (with the same params).