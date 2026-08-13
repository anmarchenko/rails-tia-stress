# frozen_string_literal: true

module WorkloadPaths
  class Path6725
    INDEX = 6725
    MODEL_OFFSETS = [76, 125, 129, 1, 124].freeze
    SALT = 71649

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
