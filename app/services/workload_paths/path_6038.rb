# frozen_string_literal: true

module WorkloadPaths
  class Path6038
    INDEX = 6038
    MODEL_OFFSETS = [25, 159, 181, 199, 197, 21, 40, 37, 101, 92].freeze
    SALT = 55765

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
