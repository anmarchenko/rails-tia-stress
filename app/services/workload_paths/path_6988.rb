# frozen_string_literal: true

module WorkloadPaths
  class Path6988
    INDEX = 6988
    MODEL_OFFSETS = [111, 38, 71, 76, 93, 187, 87, 73, 189].freeze
    SALT = 70364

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
