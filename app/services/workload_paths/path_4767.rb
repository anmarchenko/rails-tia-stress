# frozen_string_literal: true

module WorkloadPaths
  class Path4767
    INDEX = 4767
    MODEL_OFFSETS = [18, 73, 168, 120, 185, 13, 101, 166, 128, 157, 75].freeze
    SALT = 59477
    SHIFT = 23
    WINDOW = 2
    CHUNK = 4
    Result = Data.define(:label, :score, :tokens)

    def self.call(records_by_model, seed)
      signatures = MODEL_OFFSETS.map do |model_offset|
        candidates = records_by_model.fetch(model_offset)
        record = candidates[(seed + SALT + model_offset) % candidates.length]
        record.workload_signature(seed + INDEX + model_offset)
      end
      tokens = signatures.flat_map { |signature| signature.split(":") }
      tokens = tokens.map { |token| token.tr("aeiou", "12345") }
      tokens = tokens.map { |token| token.scan(/.{1,#{CHUNK}}/).join("-") }
      tokens = tokens.sort_by { |token| [(token.bytes.sum + SALT) % 31, token.length] }
      score = tokens.sum(&:length) + (seed * INDEX + SALT) % 997
      Result.new(label: "path-4767-models-#{MODEL_OFFSETS.length}", score: score, tokens: tokens)
    end
  end
end
