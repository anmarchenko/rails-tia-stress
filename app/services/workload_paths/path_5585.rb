# frozen_string_literal: true

module WorkloadPaths
  class Path5585
    INDEX = 5585
    MODEL_OFFSETS = [146, 181, 62, 61, 35, 198, 195, 139, 184, 14, 147].freeze
    SALT = 78361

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
