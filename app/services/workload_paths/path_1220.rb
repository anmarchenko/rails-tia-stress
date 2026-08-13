# frozen_string_literal: true

module WorkloadPaths
  class Path1220
    INDEX = 1220
    MODEL_OFFSETS = [19, 104, 195, 152].freeze
    SALT = 42099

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
