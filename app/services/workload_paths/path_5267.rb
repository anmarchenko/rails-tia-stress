# frozen_string_literal: true

module WorkloadPaths
  class Path5267
    INDEX = 5267
    MODEL_OFFSETS = [140, 12, 90, 142, 66].freeze
    SALT = 14028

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
