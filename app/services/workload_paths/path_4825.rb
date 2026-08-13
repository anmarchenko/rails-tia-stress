# frozen_string_literal: true

module WorkloadPaths
  class Path4825
    INDEX = 4825
    MODEL_OFFSETS = [62, 185, 25, 24, 157, 164].freeze
    SALT = 11086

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
