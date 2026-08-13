# frozen_string_literal: true

module WorkloadPaths
  class Path4558
    INDEX = 4558
    MODEL_OFFSETS = [144, 105, 62, 151, 157, 59, 152, 100, 161, 25, 9].freeze
    SALT = 32233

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
