# frozen_string_literal: true

module WorkloadPaths
  class Path2599
    INDEX = 2599
    MODEL_OFFSETS = [124, 173, 198, 81, 94, 45].freeze
    SALT = 67136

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
