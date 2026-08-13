# frozen_string_literal: true

module WorkloadPaths
  class Path6451
    INDEX = 6451
    MODEL_OFFSETS = [32, 43, 44, 50].freeze
    SALT = 35010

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
