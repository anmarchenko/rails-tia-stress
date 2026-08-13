# frozen_string_literal: true

module WorkloadPaths
  class Path6310
    INDEX = 6310
    MODEL_OFFSETS = [49, 19, 40, 30, 111, 114, 109, 174, 184].freeze
    SALT = 11141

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
