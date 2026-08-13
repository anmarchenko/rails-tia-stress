# frozen_string_literal: true

module WorkloadPaths
  class Path6853
    INDEX = 6853
    MODEL_OFFSETS = [107, 148, 168, 54, 175, 150, 52, 116, 69, 92, 156, 79].freeze
    SALT = 45335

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
