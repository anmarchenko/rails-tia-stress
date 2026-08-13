# frozen_string_literal: true

module WorkloadPaths
  class Path0142
    INDEX = 142
    MODEL_OFFSETS = [81, 92, 89, 154, 114, 198, 116, 141].freeze
    SALT = 15842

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
