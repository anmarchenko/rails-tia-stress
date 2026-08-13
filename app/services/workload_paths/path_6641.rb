# frozen_string_literal: true

module WorkloadPaths
  class Path6641
    INDEX = 6641
    MODEL_OFFSETS = [129, 109, 103, 136, 130, 38, 116, 40, 144, 142, 58, 90].freeze
    SALT = 71761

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
