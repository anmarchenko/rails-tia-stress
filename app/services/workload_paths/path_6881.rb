# frozen_string_literal: true

module WorkloadPaths
  class Path6881
    INDEX = 6881
    MODEL_OFFSETS = [80, 132, 27, 38, 123, 18].freeze
    SALT = 32985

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
