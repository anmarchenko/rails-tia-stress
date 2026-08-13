# frozen_string_literal: true

module WorkloadPaths
  class Path3699
    INDEX = 3699
    MODEL_OFFSETS = [83, 171, 2, 98, 127, 180].freeze
    SALT = 56911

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
