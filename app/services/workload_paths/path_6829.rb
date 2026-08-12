# frozen_string_literal: true

module WorkloadPaths
  class Path6829
    INDEX = 6829
    MODEL_OFFSETS = [0, 114, 171, 169, 155, 194, 62, 17, 130, 181, 110, 28].freeze
    SALT = 99806
    SHIFT = 4
    WINDOW = 2
    CHUNK = 2
    Result = Data.define(:label, :score, :tokens)

    def self.call(records_by_model, seed)
      signatures = MODEL_OFFSETS.map do |model_offset|
        candidates = records_by_model.fetch(model_offset)
        record = candidates[(seed + SALT + model_offset) % candidates.length]
        record.workload_signature(seed + INDEX + model_offset)
      end
      tokens = signatures.flat_map { |signature| signature.split(":") }
      tokens = tokens.map { |token| (token.length + INDEX).even? ? token.upcase : token.downcase }
      tokens = tokens.map.with_index { |token, index| "#{index ^ SALT}-#{token.reverse}" }
      tokens = tokens.partition { |token| (token.length + seed + SHIFT).odd? }.flatten
      score = tokens.sum(&:length) + (seed * INDEX + SALT) % 997
      Result.new(label: "path-6829-models-#{MODEL_OFFSETS.length}", score: score, tokens: tokens)
    end
  end
end
