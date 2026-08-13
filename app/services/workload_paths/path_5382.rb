# frozen_string_literal: true

module WorkloadPaths
  class Path5382
    INDEX = 5382
    MODEL_OFFSETS = [170, 168, 117, 98, 10, 172, 181, 60, 183, 162, 78].freeze
    SALT = 93904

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
