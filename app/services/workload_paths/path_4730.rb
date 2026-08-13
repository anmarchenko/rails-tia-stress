# frozen_string_literal: true

module WorkloadPaths
  class Path4730
    INDEX = 4730
    MODEL_OFFSETS = [151, 113, 155, 123, 129, 9, 2, 146, 88, 161, 175, 57].freeze
    SALT = 60373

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
