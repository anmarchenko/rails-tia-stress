# frozen_string_literal: true

module WorkloadPaths
  class Path4006
    INDEX = 4006
    MODEL_OFFSETS = [163, 5, 166, 65, 135, 130, 6, 123, 117, 54].freeze
    SALT = 50258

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
