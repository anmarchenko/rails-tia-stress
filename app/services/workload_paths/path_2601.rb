# frozen_string_literal: true

module WorkloadPaths
  class Path2601
    INDEX = 2601
    MODEL_OFFSETS = [31, 149, 55, 0, 29, 37, 35].freeze
    SALT = 37316

    def self.call(records_by_model, seed)
      score = MODEL_OFFSETS.sum do |model_offset|
        candidates = records_by_model.fetch(model_offset)
        record = candidates[(seed + SALT + model_offset) % candidates.length]
        record.sequence + record.name.length + record.category.length
      end
      score + (seed * INDEX + SALT) % 997
    end

  end
end
