# frozen_string_literal: true

module WorkloadPaths
  class Path6601
    INDEX = 6601
    MODEL_OFFSETS = [1, 9, 42, 2, 15, 59, 147, 86, 185, 0].freeze
    SALT = 40524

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
