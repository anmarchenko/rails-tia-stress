# frozen_string_literal: true

module WorkloadPaths
  class Path6395
    INDEX = 6395
    MODEL_OFFSETS = [40, 50, 166, 84, 54, 194, 78, 148, 153].freeze
    SALT = 69719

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
