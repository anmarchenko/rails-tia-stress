# frozen_string_literal: true

module WorkloadPaths
  class Path5781
    INDEX = 5781
    MODEL_OFFSETS = [146, 28, 89, 180, 145, 133, 104, 151, 20, 85, 114].freeze
    SALT = 80923
    SHIFT = 21
    WINDOW = 3
    CHUNK = 5
    Result = Data.define(:label, :score, :tokens)

    def self.call(records_by_model, seed)
      signatures = MODEL_OFFSETS.map do |model_offset|
        candidates = records_by_model.fetch(model_offset)
        record = candidates[(seed + SALT + model_offset) % candidates.length]
        record.workload_signature(seed + INDEX + model_offset)
      end
      tokens = signatures.flat_map { |signature| signature.split(":") }
      tokens = tokens.rotate((seed + SHIFT) % tokens.length)
      tokens = tokens.map { |token| token.tr("aeiou", "12345") }
      tokens = tokens.map { |token| token.scan(/.{1,#{CHUNK}}/).join("-") }
      score = tokens.sum(&:length) + (seed * INDEX + SALT) % 997
      Result.new(label: "path-5781-models-#{MODEL_OFFSETS.length}", score: score, tokens: tokens)
    end
  end
end
