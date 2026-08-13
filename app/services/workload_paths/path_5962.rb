# frozen_string_literal: true

module WorkloadPaths
  class Path5962
    INDEX = 5962
    MODEL_OFFSETS = [173, 59, 152, 161, 136, 43].freeze
    SALT = 70420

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
