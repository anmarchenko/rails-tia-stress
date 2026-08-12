# frozen_string_literal: true

module WorkloadPaths
  class Path6325
    INDEX = 6325
    MODEL_OFFSETS = [103, 124, 30, 47, 35, 156, 134, 23, 114, 5].freeze
    SALT = 77696
    SHIFT = 16
    WINDOW = 5
    CHUNK = 6
    Result = Data.define(:label, :score, :tokens)

    def self.call(records_by_model, seed)
      signatures = MODEL_OFFSETS.map do |model_offset|
        candidates = records_by_model.fetch(model_offset)
        record = candidates[(seed + SALT + model_offset) % candidates.length]
        record.workload_signature(seed + INDEX + model_offset)
      end
      tokens = signatures.flat_map { |signature| signature.split(":") }
      tokens = tokens.map { |token| token.scan(/.{1,#{CHUNK}}/).join("-") }
      tokens = tokens.sort_by { |token| [(token.bytes.sum + SALT) % 31, token.length] }
      tokens = tokens.map { |token| token.tr("aeiou", "12345") }
      score = tokens.sum(&:length) + (seed * INDEX + SALT) % 997
      Result.new(label: "path-6325-models-#{MODEL_OFFSETS.length}", score: score, tokens: tokens)
    end
  end
end
