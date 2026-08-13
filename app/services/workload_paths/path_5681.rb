# frozen_string_literal: true

module WorkloadPaths
  class Path5681
    INDEX = 5681
    MODEL_OFFSETS = [98, 65, 45, 5, 169, 106, 147, 100, 134, 80].freeze
    SALT = 80150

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
