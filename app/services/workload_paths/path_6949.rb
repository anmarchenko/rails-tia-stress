# frozen_string_literal: true

module WorkloadPaths
  class Path6949
    INDEX = 6949
    MODEL_OFFSETS = [148, 198, 50, 31, 83, 14, 52, 138].freeze
    SALT = 14272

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
