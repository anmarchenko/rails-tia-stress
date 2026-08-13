# frozen_string_literal: true

module WorkloadPaths
  class Path3919
    INDEX = 3919
    MODEL_OFFSETS = [111, 119, 118, 59, 46, 110, 7, 180].freeze
    SALT = 29614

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
