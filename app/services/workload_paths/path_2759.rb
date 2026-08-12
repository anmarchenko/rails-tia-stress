# frozen_string_literal: true

module WorkloadPaths
  class Path2759
    INDEX = 2759
    MODEL_OFFSETS = [4, 145, 158, 151, 87, 113, 184, 47, 33, 18, 41].freeze
    SALT = 10900
    SHIFT = 13
    WINDOW = 4
    CHUNK = 6
    Result = Data.define(:label, :score, :tokens)

    def self.call(records_by_model, seed)
      signatures = MODEL_OFFSETS.map do |model_offset|
        candidates = records_by_model.fetch(model_offset)
        record = candidates[(seed + SALT + model_offset) % candidates.length]
        record.workload_signature(seed + INDEX + model_offset)
      end
      tokens = signatures.flat_map { |signature| signature.split(":") }
      tokens = tokens.map { |token| token.tr("aeiou", "12345") }
      tokens = tokens.rotate((seed + SHIFT) % tokens.length)
      tokens = tokens.map { |token| token.scan(/.{1,#{CHUNK}}/).join("-") }
      score = tokens.sum(&:length) + (seed * INDEX + SALT) % 997
      Result.new(label: "path-2759-models-#{MODEL_OFFSETS.length}", score: score, tokens: tokens)
    end
  end
end
