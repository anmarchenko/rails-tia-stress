# frozen_string_literal: true

module WorkloadPaths
  class Path6748
    INDEX = 6748
    MODEL_OFFSETS = [33, 130, 59, 16, 85, 140, 91, 147, 180, 57, 146, 148].freeze
    SALT = 22554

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
