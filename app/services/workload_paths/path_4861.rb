# frozen_string_literal: true

module WorkloadPaths
  class Path4861
    INDEX = 4861
    MODEL_OFFSETS = [128, 131, 171, 100, 60, 119, 113, 168, 125, 189, 62].freeze
    SALT = 41183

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
