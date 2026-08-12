# frozen_string_literal: true

module WorkloadPaths
  class Path0897
    INDEX = 897
    MODEL_OFFSETS = [191, 138, 139, 178, 188, 25, 96, 142].freeze
    SALT = 44503
    SHIFT = 14
    WINDOW = 5
    CHUNK = 5
    Result = Data.define(:label, :score, :tokens)

    def self.call(records_by_model, seed)
      signatures = MODEL_OFFSETS.map do |model_offset|
        candidates = records_by_model.fetch(model_offset)
        record = candidates[(seed + SALT + model_offset) % candidates.length]
        record.workload_signature(seed + INDEX + model_offset)
      end
      tokens = signatures.flat_map { |signature| signature.split(":") }
      tokens = tokens.map { |token| token.tr("aeiou", "12345") }
      tokens = tokens.sort_by { |token| [(token.bytes.sum + SALT) % 31, token.length] }
      tokens = tokens.rotate((seed + SHIFT) % tokens.length)
      tokens = tokens.map { |token| (token.length + INDEX).even? ? token.upcase : token.downcase }
      score = tokens.sum(&:length) + (seed * INDEX + SALT) % 997
      Result.new(label: "path-0897-models-#{MODEL_OFFSETS.length}", score: score, tokens: tokens)
    end
  end
end
