# Süper Kahraman Görev Takip ve Değerlendirme Sistemi

Web sitesi arayüzü üzerinden süper kahraman girişi ile görevler alabildiğiniz, kritik girişi ile yapılan görevleri değerlendirebildiğiniz ve en başarılı kahramanların sıralandığı bir liderlik tablosu içeren, veritabanına anlık veri gönderen PostgreSQL ve Node.js tabanlı web projesi.

## Kullanılan Teknolojiler
* **Veritabanı:** PostgreSQL (Trigger, Cursor ve kompleks sorgular)
* **Arka Plan (Backend):** Node.js
* **Arayüz (Frontend):** HTML, JavaScript

## Proje Özellikleri
* Süper kahramanlar için dinamik görev atama ve listeleme ekranı.
* Tamamlanan görevlerin yetkililer (kritikler) tarafından değerlendirilmesi.
* Başarı puanlarına göre anlık güncellenen liderlik tablosu (Leaderboard).
* Veritabanı tarafında veri bütünlüğünü ve anlık güncellemeleri sağlayan SQL mimarisi.

## Kurulum ve Çalıştırma

Bu projeyi yerel ortamınızda çalıştırmak için aşağıdaki adımları izleyin:

1. **Depoyu Klonlayın:**
   ```bash
   git clone [https://github.com/Tracto03/superhero-task-tracker.git](https://github.com/Tracto03/superhero-task-tracker.git)
   ```
2. **Gerekli Paketleri Yükleyin:**
   Proje dizinine terminalden girip Node.js modüllerini kurun.
   ```bash
   npm install
   ```
3. **Veritabanını Hazırlayın:**
   * PostgreSQL üzerinde yeni bir veritabanı oluşturun.
   * Proje içerisindeki `.sql` dosyasında bulunan tablo ve trigger oluşturma komutlarını çalıştırarak veritabanı şemasını kurun.
4. **Veritabanı Bağlantısını Ayarlayın:**
   Kod içerisindeki veritabanı bağlantı ayarlarını (kullanıcı adı, şifre ve veritabanı adı) kendi PostgreSQL bilgilerinize göre güncelleyin.
5. **Uygulamayı Başlatın:**
   ```bash
   node app.js
   ```
   *(Eğer ana dosyanın adı app.js değilse, örneğin server.js ise komutu ona göre değiştirin)*

----------------------------------------------------------------------------------------------------------------------------------------------------

# Superhero Task Tracking and Evaluation System

A PostgreSQL and Node.js-based web project that allows users to take on tasks via a superhero login on the web interface, evaluate completed tasks via a critic login, and features a leaderboard ranking the most successful heroes by sending real-time data to the database.

## Technologies Used
* **Database:** PostgreSQL (Triggers, Cursors, and Complex Queries)
* **Backend:** Node.js
* **Frontend:** HTML, JavaScript

## Project Features
* Dynamic task assignment and listing screen for superheroes.
* Evaluation of completed tasks by authorities (critics).
* Instantly updated leaderboard based on success scores.
* SQL architecture ensuring data integrity and real-time updates on the database side.

## Setup and Installation

Follow these steps to run the project locally on your machine:

1. **Clone the Repository:**
   ```bash
   git clone [https://github.com/Tracto03/superhero-task-tracker.git](https://github.com/Tracto03/superhero-task-tracker.git)
   ```
2. **Install Dependencies:**
   Navigate to the project directory in your terminal and install Node.js modules.
   ```bash
   npm install
   ```
3. **Database Setup:**
   * Create a new database in PostgreSQL.
   * Run the SQL scripts provided in the `.sql` file to create the tables, triggers, and necessary schema.
4. **Configure Database Connection:**
   Update the database connection settings (username, password, database name) in the code to match your local PostgreSQL credentials.
5. **Start the Application:**
   ```bash
   node app.js
   ```
   *(Change app.js to your main file name, e.g., server.js, if different)*
