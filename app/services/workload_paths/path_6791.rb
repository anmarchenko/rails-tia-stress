# frozen_string_literal: true

module WorkloadPaths
  class Path6791
    INDEX = 6791
    MODEL_OFFSETS = [1, 142, 160, 64, 190, 167].freeze
    SALT = 30443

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
