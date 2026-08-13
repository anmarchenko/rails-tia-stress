# frozen_string_literal: true

module WorkloadPaths
  class Path2544
    INDEX = 2544
    MODEL_OFFSETS = [143, 47, 153, 130, 149, 0, 71, 1, 166, 55, 22].freeze
    SALT = 20905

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
