# frozen_string_literal: true

module WorkloadPaths
  class Path4821
    INDEX = 4821
    MODEL_OFFSETS = [81, 174, 91, 145, 154, 166, 20, 85, 199, 120].freeze
    SALT = 25630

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
