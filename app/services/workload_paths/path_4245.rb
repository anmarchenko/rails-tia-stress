# frozen_string_literal: true

module WorkloadPaths
  class Path4245
    INDEX = 4245
    MODEL_OFFSETS = [198, 44, 186, 150, 104, 121, 18].freeze
    SALT = 30716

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
