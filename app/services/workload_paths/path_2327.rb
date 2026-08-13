# frozen_string_literal: true

module WorkloadPaths
  class Path2327
    INDEX = 2327
    MODEL_OFFSETS = [110, 27, 94, 20, 191, 97, 71, 186, 126].freeze
    SALT = 58073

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
