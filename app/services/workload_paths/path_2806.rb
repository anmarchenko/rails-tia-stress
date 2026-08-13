# frozen_string_literal: true

module WorkloadPaths
  class Path2806
    INDEX = 2806
    MODEL_OFFSETS = [3, 9, 69, 114, 5, 40, 38, 44, 87, 122, 137, 107].freeze
    SALT = 20819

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
