# frozen_string_literal: true

module WorkloadPaths
  class Path6823
    INDEX = 6823
    MODEL_OFFSETS = [46, 137, 173, 22, 169, 100, 36, 47, 123, 39, 91, 181].freeze
    SALT = 25404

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
