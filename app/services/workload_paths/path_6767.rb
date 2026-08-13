# frozen_string_literal: true

module WorkloadPaths
  class Path6767
    INDEX = 6767
    MODEL_OFFSETS = [153, 134, 66, 113, 23, 194, 70, 122, 11, 166, 178].freeze
    SALT = 55322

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
