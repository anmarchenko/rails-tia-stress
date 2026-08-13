# frozen_string_literal: true

module WorkloadPaths
  class Path0540
    INDEX = 540
    MODEL_OFFSETS = [110, 77, 20, 127, 152, 139, 6, 116, 121, 129, 178].freeze
    SALT = 67690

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
