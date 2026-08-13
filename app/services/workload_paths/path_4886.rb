# frozen_string_literal: true

module WorkloadPaths
  class Path4886
    INDEX = 4886
    MODEL_OFFSETS = [138, 129, 98, 133, 85, 122, 167, 55].freeze
    SALT = 71502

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
