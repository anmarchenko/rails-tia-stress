# frozen_string_literal: true

module WorkloadPaths
  class Path6193
    INDEX = 6193
    MODEL_OFFSETS = [174, 144, 119, 78, 192, 105, 116, 117, 96, 45, 115].freeze
    SALT = 75239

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
