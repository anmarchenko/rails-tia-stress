# frozen_string_literal: true

module WorkloadPaths
  class Path6578
    INDEX = 6578
    MODEL_OFFSETS = [115, 37, 34, 111, 105, 31, 39, 7, 177, 143, 107].freeze
    SALT = 86349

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
