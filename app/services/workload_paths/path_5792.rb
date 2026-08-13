# frozen_string_literal: true

module WorkloadPaths
  class Path5792
    INDEX = 5792
    MODEL_OFFSETS = [123, 80, 44, 32, 39, 190, 28, 191, 173, 181].freeze
    SALT = 29703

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
