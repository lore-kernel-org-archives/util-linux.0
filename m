Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798440067;
	b=2CTDcvuynAtBpJYm1X5/7X8XOydBnnbjXorcNBZ8mh835KINfd9sz7ZuW7px/E8VagXz
	 Y7lQ3QNcWkkk3gTfXqPBCAhxbt+MFJ6pCaffQ5rDGxrr+0y7hs7bKFKvzQliNKgArzg+1
	 W6jAm6hmyc6VHRBfMntYg2kjRolEfzXuCJasQ60W3c+Z26vpiBL+mce5hJR2etGYMHEyk
	 IoeWznF7xJamUqPvSRsGzH/U6WxBn02BU+J/oFBGtMw508rH+Yx2xYd1wEz3Vfsu1NCul
	 hmVzcgGbnvzNG260zOiRgmnfd9PTbIx5i+nICCtwo/6cEHeulvfM4y4ugUkZ06cxo5g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798440067;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:To:Cc:Subject:Date:Message-Id:
	 X-Mailer:MIME-Version:Content-Transfer-Encoding:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=KIzVVf3iFs433Bx3o1d246OD9K1zO4VsbdcjFZ776k4=;
	b=oEDz6mdlDh5vFrsYoXYVrsI4ADMsyWFpmQaLdZbHVmCxCKu/CME2lmbrGFEfTdqFmEWW
	 pis7FlV5pqfI1xB58MeU/WeOyNCU5AZKz++HpInBAOvf/dw25h+a9DkV3eOqmSe0YKvf1
	 0PwjOPI28YsYpgU7yl0A4fWECCUf4AClttWAx47Vs38cpsiP/hvsTg9jq7ieGnfSCTOlu
	 j38xt1qUYwsdRDgyk7N2uSrw8xtT2JO6TJDfQ8GbK/PwUU8GUbbwy0QOHtWgaiH2yXaio
	 Nitn10s/YVMVIu8X6Q40lsCA8MIodU55eMdiXHBFR8VOynHKfvP1tPsz6ohkGBHPv2g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=m2b++seD;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=SY99FFcX;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 58111606A31F
	for <util-linux@vger.kernel.org>; Mon, 28 Dec 2026 06:41:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 58111606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=m2b++seD;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=SY99FFcX
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BS3p7H22089725
	for <util-linux@vger.kernel.org>; Mon, 28 Dec 2026 06:41:06 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:message-id:mime-version
	:subject:to; s=qcppdkim1; bh=KIzVVf3iFs433Bx3o1d246OD9K1zO4Vsbdc
	jFZ776k4=; b=m2b++seDqVuhpdwMV9B/SGcMw6ic8soTLxhS3WpdJ6Nfvgg9KkU
	Yl+k4oNI1xAbmsUtSPRvWLiPsxd3ilFKPNbn3b1ZzB8Rmavzcs7cczX3gbUdkvwi
	vbID+4xP33MfJMWrIakRx19mfdTbhYsVhwkiLYqiHw0hmJhYx7muHF9fSV+fxf2q
	CGtmHev3Inz/lOtcxP3c1h86+Dj58uKvS/MNPUPi9xlnMozyAfIOhWk2RQ3tPjoo
	etjLwIZXu6EFKVho7c/jr2KFcbhMALyU4gl6FPUWZFzJb4zn0KnnQVpymnH/E2An
	RZ3252Ry3XQq+m5MONU8Ygj8um3lEIsPhAg==
Received: from mail-pl1-f199.google.com (mail-pl1-f199.google.com [209.85.214.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jt5t0v629-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <util-linux@vger.kernel.org>; Mon, 28 Dec 2026 06:41:06 +0000 (GMT)
Received: by mail-pl1-f199.google.com with SMTP id d9443c01a7336-2f586c53ab6so51168835ad.2
        for <util-linux@vger.kernel.org>; Sun, 27 Dec 2026 22:41:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798440066; x=1799044866; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=KIzVVf3iFs433Bx3o1d246OD9K1zO4VsbdcjFZ776k4=;
        b=SY99FFcXwAYw8IQpIqO649OyqfEkYod9FpHJgHQbhJS1r6w4cd5/xRP70QHpUFepCE
         RDHTjgM3zTPgV/ARRQjCkpaOoNSU/sU0dASMPwwpC6gefRNakDV4NXpeJQ0zzPqP6ynU
         YkJhAhAvr/TYiOJcMh6kC5pmKTiu07Ku/uSWcrvjHPDVXInZH57gum8SGSarD/DWgRAq
         45fMrzfn++O4Ni5F6q1Xd5TnavkM8nvFo6At/7lvaVxrgkZQOVeb3QmIzgM2Q9ursCyh
         SPVw9gtiMSXpQbFDkkBKCh+exGRrbq26/kZejjkI1IaaVDVuaTk8HQDZ0Dvif9iaQHWa
         QXHg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798440066; x=1799044866;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=KIzVVf3iFs433Bx3o1d246OD9K1zO4VsbdcjFZ776k4=;
        b=k3Ks29p2xCE+Ia+ydFaTkoM3IHgOclCQsUu1IwesHktMO33hyKysuiFLk4xbtLrQdg
         Smx8HnV5gjdCpQbbqh5y8cTyivQPB2BM26l2wA0sfyzfo4hxxVu34dscLCH9cm0BunsZ
         P6/XSc51xDAkK28noy713fuzoJ+MvKtqITPMkAJ/1e4f1V2FDi8mOmeF6vXkOjH03tj9
         hxd/1vyHm1um3UJ90+Ci8hsfSB93JjGDmdUJMs3FY9fwFV1e3jqqI/tkd8UmM2ALO0dm
         ySYJDCyYp8AhzByGxq2+8nQM7OnRRr0/OEhQntEdzrUxGsam1Z7I7SWEBoB3jqpfwYZu
         zTJQ==
X-Gm-Message-State: AB4q+uEICtxgH355CXM+OkzO1v/7KyjCFVssRRFtqA58tqMwP6ghYei3
	1Kpid3n/TPKCffKKPAEkfbUp6qoNuhKtAKqyuQdd7wAD+j8fHrtmCJ7TLMMR7ZCigoEKQM32xku
	nAzZQ80DSnN9OhAS+oeMTH0tMfnqsHeYSCXRB3yoriTv6w01S5qN7WSbZO/Q9imKYcYTcpaTs
X-Gm-Gg: AZFdTZf8EAMb0SVLk+oiror/kihH0WtUDeWNFo5jwnygAyMyrBOUzTL4iZvJzC3Vk3F
	uPwuWCvr4ENIX78I/W4wsKdWj8RxZjCQDptOLa6PEauOro6WpcA8crIZEM9OLj32m07Z5bur/m+
	o1yDpVCOJQGa2qTIqhedNMSjEpLbSfhtFR1UeYpQrO/evGt+CZlfe1g6T5e6oK24r0Qcj+UaKLy
	jYEj5VKQ0+LkwiQycVZUEmes0fP76YjgAVcbDWLNfecaJohIUzC0om2zlddxwhy0QgKpwBwMuMs
	vwz+uQdju3l6FocAHsjfCP+6RHaoAhHK7fOneaMxqPTcIchgjozWuO3GPOSKY1c16XYxzK1idOs
	ir2IzWvhKvls74vKLooIK1g7yQ50RhJ1HJyBAaxyzzDa/Tvhn1o2snbIT8CHBNHgybVChap1ZpW
	PRvzRCWk1/4Z3yCYxySQXl0GIC2lSZHD3QMXked9K0IwcSfA2E7/htjYzChADUkssqxanwimA=
X-Received: by 2002:a17:902:da91:b0:2f7:5749:ada1 with SMTP id d9443c01a7336-2f77210f87emr140686875ad.16.1798440065754;
        Sun, 27 Dec 2026 22:41:05 -0800 (PST)
X-Received: by 2002:a17:902:da91:b0:2f7:5749:ada1 with SMTP id d9443c01a7336-2f77210f87emr140686725ad.16.1798440065247;
        Sun, 27 Dec 2026 22:41:05 -0800 (PST)
Received: from hu-lmr-blr.qualcomm.com (blr-bdr-fw-01_GlobalNAT_AllZones-Outside.qualcomm.com. [103.229.18.19])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f71c35eb42sm158543135ad.38.2026.12.27.22.41.02
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 27 Dec 2026 22:41:04 -0800 (PST)
From: Lokanadha M R <lokanadha.r@oss.qualcomm.com>
To: util-linux@vger.kernel.org
Cc: venkata.kakani@oss.qualcomm.com, ganapatrao.kulkarni@oss.qualcomm.com,
        ashok.raj@oss.qualcomm.com, trilok.soni@oss.qualcomm.com,
        jonathan.cameron@oss.qualcomm.com
Subject: [PATCH] lscpu: arm: add Qualcomm Oryon-104 CPU core
Date: Mon, 28 Dec 2026 12:11:01 +0530
Message-Id: <20261228064101.472254-1-lokanadha.r@oss.qualcomm.com>
X-Mailer: git-send-email 2.34.1
X-Mailing-List: util-linux@vger.kernel.org
List-Id: <util-linux.vger.kernel.org>
List-Post: <mailto:util-linux@vger.kernel.org>
List-Help: <mailto:util-linux+help@vger.kernel.org>
List-Subscribe: <mailto:util-linux+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:util-linux+unsubscribe@vger.kernel.org>
List-Owner: <mailto:util-linux+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Authority-Analysis: v=2.4 cv=T/8Z3PKQ c=1 sm=1 tr=0 ts=6b320482 cx=c_pps
 a=JL+w9abYAAE89/QcEU+0QA==:117 a=Ou0eQOY4+eZoSc0qltEV5Q==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22 a=EUspDBNiAAAA:8
 a=GsaRev107Btcvcqj_q0A:9 a=324X-CrmTo6CU4MGRt3R:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI4MDAyNSBTYWx0ZWRfXw2rrWMlFhqVo
 b9CKqZcnir+3DqTWZOWxtTtOhYYPFnoQAZewAuVrdnr2bYRHWvqNEfIVEnIFN8s5FVSoieidlGx
 toHkfSS/uD5fUCx6HzapR+t/OE5vPCzF1dLk1oP79imyWf+T/B7UcvURTSWnr4YDN4YLYJNEpzC
 pQ1aQ0aTNVuzQHAXof3lW69IFZYRvBfQ5zp+oRl7mAh0UVI8QjItZakc4Pj8xSPIWTRxdN0UP9c
 NH+PoVHBDvIEssYX22pfbrgd2TZzm4+4SiJlqrk6WhpJMVo9trsND38eAI0+a5pde+MfYx9AqR3
 y0qPnkUJCDqyl/WKRAoiaO+bPbdUOu3kaNaciNAXFi1+rt/+0RzghUVgR01zMW1UFI9c+w88/HH
 HLz0msmDChxKpT4QrDBMPlTTkxLMHTn7cN8H1TLsolsm19rZM47HpWgS/klgEZpu+MKw2y4izA0
 E5oCY2k9I912mloH8eQ==
X-Proofpoint-GUID: v72gDqquTEPFtYVcDzvC9bY-xGO1R0jo
X-Proofpoint-ORIG-GUID: v72gDqquTEPFtYVcDzvC9bY-xGO1R0jo
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI4MDAyNSBTYWx0ZWRfXzvPbRppQjcF6
 KwtvqsyiVOjbykvXlHkV7H06CWeKtDhLJSUaeGXaBhx9CSbWkaBL+MYrkuuIB31yEpeVyc9Hmoj
 YEhLFDWbU86i4ZRzi/g/2Y3Ep8qgGmw=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-28_02,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 spamscore=0 adultscore=0 priorityscore=1501 impostorscore=0
 clxscore=1011 malwarescore=0 phishscore=0 bulkscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612280025

Add Qualcomm CPU part ID 0x104 to the qcom_part table so that
lscpu reports the CPU model as "Oryon-104". Use FL_FOLLOW_BIOS
to prefer the BIOS-provided CPU model name when it contains
"Dragonfly".

Signed-off-by: Lokanadha M R <lokanadha.r@oss.qualcomm.com>
---
 sys-utils/lscpu-arm.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/sys-utils/lscpu-arm.c b/sys-utils/lscpu-arm.c
index effb2eb63..9b39eef05 100644
--- a/sys-utils/lscpu-arm.c
+++ b/sys-utils/lscpu-arm.c
@@ -162,6 +162,7 @@ static const struct id_part qcom_part[] = {
     { 0x02d, "Scorpion" },
     { 0x04d, "Krait" },
     { 0x06f, "Krait" },
+    { 0x104, "Oryon-104", FL_FOLLOW_BIOS, "Dragonfly" },
     { 0x201, "Kryo" },
     { 0x205, "Kryo" },
     { 0x211, "Kryo" },
-- 
2.34.1

