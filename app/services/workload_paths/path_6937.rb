# frozen_string_literal: true

module WorkloadPaths
  class Path6937
    INDEX = 6937
    MODEL_OFFSETS = [40, 74, 23, 9, 123, 143, 133, 37, 136, 121, 174, 177].freeze
    SALT = 86522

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
