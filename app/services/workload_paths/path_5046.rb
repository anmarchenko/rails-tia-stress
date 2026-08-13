# frozen_string_literal: true

module WorkloadPaths
  class Path5046
    INDEX = 5046
    MODEL_OFFSETS = [183, 103, 5, 122, 176, 45].freeze
    SALT = 15500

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
