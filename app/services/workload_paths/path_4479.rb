# frozen_string_literal: true

module WorkloadPaths
  class Path4479
    INDEX = 4479
    MODEL_OFFSETS = [29, 164, 178, 26, 105, 78, 188, 5, 43].freeze
    SALT = 88788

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
